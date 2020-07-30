From: "reinhardt" <reinhardt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Thu, 30 Jul 2020 09:20:39 +0000
Message-ID: <84232.c666253276@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-666253276
X-GitHub-Login: reinhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting an error when installing qutebrowser with this branch:

`/build/PyQtWebEngine-5.15.0/QtWebEngineWidgets/sipQtWebEngineWidgetsQWebEngineCertificateError.cpp:368:99: error: ‘CertificateKnownInterceptionBlocked’ is not a member of ‘QWebEngineCertificateError’`

Is it worth writing a full report of this?
