From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Compute Engine image fails to fetch SSH keys
Date: Thu, 06 Dec 2018 20:47:43 +0000
Message-ID: <24273.c445024182@nixpkgs.nixlore.dev>
In-Reply-To: <24273@nixpkgs.nixlore.dev>
References: <24273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24273#issuecomment-445024182
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work to fix this is going on in https://github.com/NixOS/nixpkgs/pull/51566, which uses libnss, pam and metadata.google.internal to configure accounts and ssh keys via oslogin.
