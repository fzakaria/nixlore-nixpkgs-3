From: "bernadinm" <bernadinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: user passwords dont get removed after removing it in configuration.nix
Date: Fri, 12 Oct 2018 22:42:46 +0000
Message-ID: <47813.c429482071@nixpkgs.nixlore.dev>
In-Reply-To: <47813@nixpkgs.nixlore.dev>
References: <47813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47813#issuecomment-429482071
X-GitHub-Login: bernadinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow! Thank you @symphorien. This worked. I wasn't aware of this flag and that it was set to true by default. Changing it to false worked. 

Marking this as closed.
