From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration: use Net::DBus to retrieve the list of units
Date: Thu, 17 Aug 2017 13:56:14 +0000
Message-ID: <28206.c323081040@nixpkgs.nixlore.dev>
In-Reply-To: <28206@nixpkgs.nixlore.dev>
References: <28206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28206#issuecomment-323081040
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-infect just runs it from the store, using the same shebang line it would use on NixOS, and hence the same interpreter and libraries: https://github.com/elitak/nixos-infect/blob/769dce60c939add8fae5bc9f03fc96d8661a76a7/nixos-infect#L235
If you have any further concerns about this not working, please do actually test it and post error output.
