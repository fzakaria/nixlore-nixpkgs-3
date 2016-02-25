From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable channel hasn't updated in a week
Date: Thu, 25 Feb 2016 09:16:53 +0000
Message-ID: <13439.c188684120@nixpkgs.nixlore.dev>
In-Reply-To: <13439@nixpkgs.nixlore.dev>
References: <13439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13439#issuecomment-188684120
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `fc-cache` seems to fail in `rackspace-*` machines, maybe they have too old nix to support `passAsFile`.
