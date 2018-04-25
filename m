From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd doesn't work for EFI updates
Date: Wed, 25 Apr 2018 11:50:48 +0000
Message-ID: <39386.c384259415@nixpkgs.nixlore.dev>
In-Reply-To: <39386@nixpkgs.nixlore.dev>
References: <39386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39386#issuecomment-384259415
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Anton-Latukha fwupd is already socket activated so it does not run until needed. Regarding auto-stopping, see the following upstream issue: https://github.com/hughsie/fwupd/issues/417
