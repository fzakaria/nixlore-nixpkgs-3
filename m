From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser cannot install extension via browser
Date: Sat, 21 Oct 2017 16:00:31 +0000
Message-ID: <30443.c338412550@nixpkgs.nixlore.dev>
In-Reply-To: <30443@nixpkgs.nixlore.dev>
References: <30443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30443#issuecomment-338412550
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yeah I forgot about that ... I'll make a note to maybe add some logic to remove the symlink if it exists.
