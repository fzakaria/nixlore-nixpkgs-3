From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] breezy: init at 3.0.2
Date: Sun, 23 Feb 2020 23:34:17 +0000
Message-ID: <80808.c590130045@nixpkgs.nixlore.dev>
In-Reply-To: <80808@nixpkgs.nixlore.dev>
References: <80808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80808#issuecomment-590130045
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>but it might be useful to do a `pythonImportsCheck = [ "lazr.package" ];`

I've added it to`lazr.restfulclient`. I tried to add to `lazr.uri`, but it fails; I'm not sure why.
