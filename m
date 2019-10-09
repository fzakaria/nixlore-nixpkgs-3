From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] truvari: init at 1.3.2
Date: Wed, 09 Oct 2019 21:37:02 +0000
Message-ID: <70877.c540211577@nixpkgs.nixlore.dev>
In-Reply-To: <70877@nixpkgs.nixlore.dev>
References: <70877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70877#issuecomment-540211577
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You've used an older version of progressbar2 (note that progressbar and progressbar2 are separate projects, despite the latter being at major release 3.x 🙄 ). Can you try with the existing progressbar2 3.4.2?
