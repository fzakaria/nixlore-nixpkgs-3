From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql: mysql postStart fails if initialScript and/or initialDatabases take too long
Date: Sat, 30 Apr 2016 17:04:46 +0000
Message-ID: <14730.c215979221@nixpkgs.nixlore.dev>
In-Reply-To: <14730@nixpkgs.nixlore.dev>
References: <14730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14730#issuecomment-215979221
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. I don't need that feature anymore. I just wanted to document the issue.
Either document the limitations or remove the feature completely - it just 
seems to be a bit unstable / hackish if a SQL script / database dump could
prevent the nixos build from succeeding.
