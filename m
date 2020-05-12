From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Tue, 12 May 2020 12:27:10 +0000
Message-ID: <86561.c627311020@nixpkgs.nixlore.dev>
In-Reply-To: <86561@nixpkgs.nixlore.dev>
References: <86561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86561#issuecomment-627311020
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@max-wittig this config is working fine on my server. Please check the logs: `journalctl -u gitlab-runner.service`.
