From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Google Compute Engine image module
Date: Mon, 26 Nov 2018 08:55:26 +0000
Message-ID: <49854.c441563005@nixpkgs.nixlore.dev>
In-Reply-To: <49854@nixpkgs.nixlore.dev>
References: <49854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49854#issuecomment-441563005
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Tested the built image on GCE. I can log in with `gcloud` SSH command and `nixos-rebuild switch` with additional configurations.

Notice that the service `fetch-ssh-keys` is removed, because this service is not going to work anymore (cf. #24273).
