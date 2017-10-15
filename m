From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser cannot install extension via browser
Date: Sun, 15 Oct 2017 22:08:13 +0000
Message-ID: <30443.c336745211@nixpkgs.nixlore.dev>
In-Reply-To: <30443@nixpkgs.nixlore.dev>
References: <30443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30443#issuecomment-336745211
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that only the from-source bundle supports declarative extensions. It also supports installing additional extensions from within the browser.

I think allowing that for the prebuilt bundle should be easy enough, I'll look into it.
