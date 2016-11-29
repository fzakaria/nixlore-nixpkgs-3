From: "tindzk" <tindzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow: protobuf-3.0.0-beta-2 not supported for interpreter python3.5m
Date: Tue, 29 Nov 2016 14:08:30 +0000
Message-ID: <20738.c263579055@nixpkgs.nixlore.dev>
In-Reply-To: <20738@nixpkgs.nixlore.dev>
References: <20738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20738#issuecomment-263579055
X-GitHub-Login: tindzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same problem. You could try out my updated TensorFlow package from https://github.com/NixOS/nixpkgs/pull/20794. It is compatible with Python 2 and 3.
