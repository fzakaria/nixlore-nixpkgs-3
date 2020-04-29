From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt5: qtdeclarative pkg-config missing an include path
Date: Wed, 29 Apr 2020 14:03:41 +0000
Message-ID: <52457.c621231497@nixpkgs.nixlore.dev>
In-Reply-To: <52457@nixpkgs.nixlore.dev>
References: <52457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52457#issuecomment-621231497
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely caused by this line: https://github.com/qt/qtbase/blob/b4e17a48646a1d2156b7d56ab6003db46af79cec/qmake/generators/makefile.cpp#L3391-L3392
