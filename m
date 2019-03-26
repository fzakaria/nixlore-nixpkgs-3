From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero-gui: fix missing qml imports
Date: Tue, 26 Mar 2019 23:34:45 +0000
Message-ID: <57921.c476895402@nixpkgs.nixlore.dev>
In-Reply-To: <57921@nixpkgs.nixlore.dev>
References: <57921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57921#issuecomment-476895402
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this when I start it:
```
2019-03-26 23:33:59,733 INFO  [default] Page size: 4096
2019-03-26 23:34:01.830	    7f69f527cc40	WARN 	frontend	src/wallet/api/wallet.cpp:367	app startd (log: /home/infinisil/.cache/monero-project/monero-core/monero-wallet-gui.log)
2019-03-26 23:34:01.853	    7f69f527cc40	WARN 	frontend	src/wallet/api/wallet.cpp:367	Qt:5.12.0 | screen: 2560x1440 - dpi: 96.2922 - ratio:0.849972
2019-03-26 23:34:06.665	    7f69f527cc40	WARN 	frontend	src/wallet/api/wallet.cpp:367	QQmlApplicationEngine failed to load component
2019-03-26 23:34:06.665	    7f69f527cc40	WARN 	frontend	src/wallet/api/wallet.cpp:367	qrc:/main.qml:1544 Type WizardMain unavailable
qrc:/wizard/WizardMain.qml:264 Type WizardWelcome unavailable
qrc:/wizard/WizardWelcome.qml:30 module "QtQuick.XmlListModel" is not installed

2019-03-26 23:34:06.665	    7f69f527cc40	ERROR	frontend	src/wallet/api/wallet.cpp:371	Error: no root objects
```
