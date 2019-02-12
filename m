From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocs: init at 18.12.0
Date: Tue, 12 Feb 2019 21:17:37 +0000
Message-ID: <55584.c462938712@nixpkgs.nixlore.dev>
In-Reply-To: <55584@nixpkgs.nixlore.dev>
References: <55584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55584#issuecomment-462938712
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok so to test I tried the following file: https://github.com/KDE/rocs/blob/master/Examples/BreadthFirstSearch/bfs.rocs (downloaded with `View Raw`).

I get the following messages on the console when I try to open it (and nothing else happens in the UI):

```

org.kde.kcoreaddons: KDirWatch: "/tmp/rocs-dxyQLx" is a directory. Use addDir!
Graph document index invalid, aborting change of current document.
org.kde.rocs.graphtheory.general: "qrc:/libgraphtheory/qml/Scene.qml:22 module \"QtQuick.Controls\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:24 module \"QtQuick.Dialogs\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:21 module \"QtQuick\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:23 module \"QtQuick.Layouts\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:25 module \"QtQml.StateMachine\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:22 module \"QtQuick.Controls\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:24 module \"QtQuick.Dialogs\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:21 module \"QtQuick\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:23 module \"QtQuick.Layouts\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:25 module \"QtQml.StateMachine\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:22 module \"QtQuick.Controls\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:24 module \"QtQuick.Dialogs\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:21 module \"QtQuick\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:23 module \"QtQuick.Layouts\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:25 module \"QtQml.StateMachine\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:22 module \"QtQuick.Controls\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:24 module \"QtQuick.Dialogs\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:21 module \"QtQuick\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:23 module \"QtQuick.Layouts\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:25 module \"QtQml.StateMachine\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:22 module \"QtQuick.Controls\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:24 module \"QtQuick.Dialogs\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:21 module \"QtQuick\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:23 module \"QtQuick.Layouts\" is not installed\nqrc:/libgraphtheory/qml/Scene.qml:25 module \"QtQml.StateMachine\" is not installed\n"
```
