From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iTerm2: 2.1.4 -> 3.0.2 and refactoring
Date: Thu, 23 Jun 2016 17:44:05 +0000
Message-ID: <16459.c228126469@nixpkgs.nixlore.dev>
In-Reply-To: <16459@nixpkgs.nixlore.dev>
References: <16459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16459#issuecomment-228126469
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think xcode needs to have the user provide it with a xcode.dmg file, currently. At some point we should make a wrapper around the provided "XCode tools" without any of the extra stuff. They should be available for anyone after you run "xcode-select --install".
