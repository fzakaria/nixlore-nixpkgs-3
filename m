From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change handle from c0dehero to pyrolagus
Date: Fri, 07 Jun 2019 22:24:18 +0000
Message-ID: <62841.c500057916@nixpkgs.nixlore.dev>
In-Reply-To: <62841@nixpkgs.nixlore.dev>
References: <62841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62841#issuecomment-500057916
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The eval [breaks](https://gist.github.com/GrahamcOfBorg/482b7f451bd409ee3c745747e538c31c) because of the package you did not change.

Considering it hasn't been updated, and you're not maintaining it anymore, this PR could use an empty list for its maintainers attribute, and another PR could be opened to remove it, in case this warrants more discussion. (Though I don't think it would be an issue.)
