From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt Quick Designer is disabled in qtquick 3.2.x
Date: Fri, 14 Aug 2015 12:05:36 +0000
Message-ID: <4893.c131087209@nixpkgs.nixlore.dev>
In-Reply-To: <4893@nixpkgs.nixlore.dev>
References: <4893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4893#issuecomment-131087209
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With qtsdk-3.2.1-qt-5.3.2 (in master now) the "Design" button is working (it takes you to the design view). However, the QML module is not found, so there is an error message pop-up. The same error prevents building QtQuick apps.

I'm currently attempting to fix doc/examples/qml in qt5SDK.
