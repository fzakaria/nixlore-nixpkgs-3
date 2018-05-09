From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GCE: pull the ssh host keys from the metadata service as expected by NixOps.
Date: Wed, 09 May 2018 21:59:30 +0000
Message-ID: <39654.c387888523@nixpkgs.nixlore.dev>
In-Reply-To: <39654@nixpkgs.nixlore.dev>
References: <39654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39654#issuecomment-387888523
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why did you make it fail if there is no SSH host keys in metadata (which is a normal situation for normal users)? Is there no other way to make it work with nixops, only hardcoded host SSH key?
