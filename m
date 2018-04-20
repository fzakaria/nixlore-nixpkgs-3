From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cli-visualizer: 1.6 -> 1.7
Date: Fri, 20 Apr 2018 20:59:31 +0000
Message-ID: <39256.c383220842@nixpkgs.nixlore.dev>
In-Reply-To: <39256@nixpkgs.nixlore.dev>
References: <39256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39256#issuecomment-383220842
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill What's the exit code when it aborts for you? nixpkgs-update uses the merge base of staging and master to do it's work, so maybe that's not currently broken?
