From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QtPass not prompting for gpg password
Date: Wed, 23 Aug 2017 10:01:19 +0000
Message-ID: <28335.c324282513@nixpkgs.nixlore.dev>
In-Reply-To: <28335@nixpkgs.nixlore.dev>
References: <28335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28335#issuecomment-324282513
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, recently Qt apps on nixpkgs master started looking for some dependencies in $PATH. So running directly from the store (./result/bin/qt-application) may not work properly. Rather, the application must be _installed_ with nix-env to work.
