From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: do strip, with proper fix
Date: Wed, 31 Aug 2016 00:30:37 +0000
Message-ID: <18132.c243623806@nixpkgs.nixlore.dev>
In-Reply-To: <18132@nixpkgs.nixlore.dev>
References: <18132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18132#issuecomment-243623806
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proper fix would be https://github.com/NixOS/patchelf/pull/98. But that is too late for 16.09, so this is a nice solution for the time being.

I will merge this along with #17916 tomorrow (since they rebuild roughly the same stuff).
