import { FasieLogo } from "@shared/ui";
import styles from "./commonFooter.module.scss";

export default function CommonFooter() {
	return (
		<footer>
			<div className={styles.content}>
				<FasieLogo />
				<p>
					Проект создан при поддержке Федерального государственного
					бюджетного учреждения &laquo;Фонд содействия развитию малых
					форм предприятий в научно-технической сфере в рамках
					программы &laquo;Студенческий стартап&raquo; федерального
					проекта &laquo;Платформа университетского технологического
					предпринимательства&raquo;.
				</p>
			</div>
		</footer>
	);
}
