From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parity: init at 1.6.5
Date: Tue, 06 Jun 2017 09:09:56 +0000
Message-ID: <24396.c306427575@nixpkgs.nixlore.dev>
In-Reply-To: <24396@nixpkgs.nixlore.dev>
References: <24396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24396#issuecomment-306427575
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parity needs to have `__noChroot = true;` due to fetching of git dependencies.
