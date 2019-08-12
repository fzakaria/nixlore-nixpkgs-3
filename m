From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use EnvironmentFile when passing environment into systemd services
Date: Mon, 12 Aug 2019 19:12:43 +0000
Message-ID: <22829.c520557201@nixpkgs.nixlore.dev>
In-Reply-To: <22829@nixpkgs.nixlore.dev>
References: <22829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22829#issuecomment-520557201
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut you hitting any issues? systemd now allows really long lines (not sure exact number, maybe 1MB?) so it's not really much of an issue any more. I think it's OK to close this.
