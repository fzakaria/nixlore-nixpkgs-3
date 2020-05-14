From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skopeo: add wrapper
Date: Thu, 14 May 2020 09:56:32 +0000
Message-ID: <87659.c628528801@nixpkgs.nixlore.dev>
In-Reply-To: <87659@nixpkgs.nixlore.dev>
References: <87659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87659#issuecomment-628528801
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without a policy file it will stop working but passing `--insecure-policy` will allow it to work.
