From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-router: init at 0.2.3
Date: Wed, 05 Dec 2018 21:21:18 +0000
Message-ID: <51445.c444653132@nixpkgs.nixlore.dev>
In-Reply-To: <51445@nixpkgs.nixlore.dev>
References: <51445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51445#issuecomment-444653132
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Valid point! Thanks. I injected the metadata needed through Go ldflags (1c263175f2df893e7efbe02e1b1c639216855502). Kube-router apparently intents the `built on ...` part to contain a date, but in the name of reproducibility I just inserted `NixOS`. What do you think? Prefer epoch here?
