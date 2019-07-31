From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] kde_applications: 19.04.1 -> 19.08.0; kdeFrameworks: 5.58 -> 5.61; plasma-5: 5.15.5 -> 5.16.4
Date: Wed, 31 Jul 2019 17:06:25 +0000
Message-ID: <65561.c516936663@nixpkgs.nixlore.dev>
In-Reply-To: <65561@nixpkgs.nixlore.dev>
References: <65561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65561#issuecomment-516936663
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I can see is that Clock.qml is trying to include "QtQuick.Controls 2.5" but according to the [doc](https://doc.qt.io/qt-5/qtquickcontrols-index.html), this version never existed (2.12 came after 2.4)
