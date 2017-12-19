From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uwsgi does not find pcre
Date: Tue, 19 Dec 2017 02:45:56 +0000
Message-ID: <32825.c352623545@nixpkgs.nixlore.dev>
In-Reply-To: <32825@nixpkgs.nixlore.dev>
References: <32825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32825#issuecomment-352623545
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try installing `(uwsgi.override { plugins = [ "python3" ]; })`?
