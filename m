From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: gmime3: init at 3.0.1
Date: Thu, 31 Aug 2017 19:57:42 +0000
Message-ID: <28796.c326404111@nixpkgs.nixlore.dev>
In-Reply-To: <28796@nixpkgs.nixlore.dev>
References: <28796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28796#issuecomment-326404111
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for having the `propagatedBuildInputs` was that when I went to build notmuch GMime 3 would not be detected, what I found weird, but well.
