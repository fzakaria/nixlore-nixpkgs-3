From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox, firefox-bin: 60.0.1 -> 60.0.2, firefox-esr: 52.8.0esr -> 52.8.1esr, 60.0.1esr -> 60.0.2esr [Critical security fix]
Date: Thu, 07 Jun 2018 11:31:16 +0000
Message-ID: <41607.c395388045@nixpkgs.nixlore.dev>
In-Reply-To: <41607@nixpkgs.nixlore.dev>
References: <41607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41607#issuecomment-395388045
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails because Firefox requires NSS 3.36.4. I will update this PR and change target branch to `staging`.
