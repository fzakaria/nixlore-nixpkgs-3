From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: Enable tests
Date: Mon, 13 Nov 2017 13:20:23 +0000
Message-ID: <31582.c343916614@nixpkgs.nixlore.dev>
In-Reply-To: <31582@nixpkgs.nixlore.dev>
References: <31582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31582#issuecomment-343916614
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! BTW the difference between `buildPythonPackage` and `buildPythonApplication` is that the latter does not prepend python version to the name of the package. I've fixed it in a2bebdd6cedb58819cc1738282b9f02964d34a9a.
