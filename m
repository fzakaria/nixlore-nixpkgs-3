From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] INGInious: provide a NixOS module
Date: Mon, 13 Jun 2016 19:05:22 +0000
Message-ID: <16086.c225677159@nixpkgs.nixlore.dev>
In-Reply-To: <16086@nixpkgs.nixlore.dev>
References: <16086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16086#issuecomment-225677159
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda, I renamed local to backendType as you suggested. I could not do much about the indentation however, as it seems right to me.
I also moved the docker-sync service to the section specific to the local backend.
