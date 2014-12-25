From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] New python package: percol-0.0.7
Date: Thu, 25 Dec 2014 14:01:23 +0000
Message-ID: <5467.c68104107@nixpkgs.nixlore.dev>
In-Reply-To: <5467@nixpkgs.nixlore.dev>
References: <5467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5467#issuecomment-68104107
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails for python3 (ref. travis). Try adding "disabled = isPy3k;".
