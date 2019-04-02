From: "tesq0" <tesq0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn: init at 1.32.8
Date: Tue, 02 Apr 2019 10:38:13 +0000
Message-ID: <57205.c478940413@nixpkgs.nixlore.dev>
In-Reply-To: <57205@nixpkgs.nixlore.dev>
References: <57205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57205#issuecomment-478940413
X-GitHub-Login: tesq0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sib-null Yes, it would. 
You would need to add this to your settings.json in vscode:
`"omnisharp.path": "full/path/to/omnisharp"` (like "/home/someuser/.nix-profile/bin/omnisharp")
