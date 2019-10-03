From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures: 19.09 edition
Date: Thu, 03 Oct 2019 16:08:21 +0000
Message-ID: <68361.c538012765@nixpkgs.nixlore.dev>
In-Reply-To: <68361@nixpkgs.nixlore.dev>
References: <68361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68361#issuecomment-538012765
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

go currently defaults to `1.12.*` in the release. I'm not sure how go handles their versioning but that could be a difficult change to backport to just fix a test. If picking a certain commit didn't fix it it's likely there isn't one.
