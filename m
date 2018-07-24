From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid using aliases, disallow aliases in release
Date: Tue, 24 Jul 2018 11:32:21 +0000
Message-ID: <43692.c407374027@nixpkgs.nixlore.dev>
In-Reply-To: <43692@nixpkgs.nixlore.dev>
References: <43692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43692#issuecomment-407374027
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All of the hash changes were either related to removing unwanted whitespace or removing duplicate listed inputs. It appears very common for packages to do something weird like `buildInputs = [ lvm2 devicemapper ];`

Do such things in separate commits, it becomes much, *much* easier to review.
