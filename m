From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify distinction between the two seemingly unrelated sets of node packages
Date: Tue, 28 Feb 2017 05:03:33 +0000
Message-ID: <23259.c282943174@nixpkgs.nixlore.dev>
In-Reply-To: <23259@nixpkgs.nixlore.dev>
References: <23259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23259#issuecomment-282943174
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also unclear is how to make ad-hoc modifications to particular packages. For example, I think `leveldown` is a binding to `leveldb`, and as such needs the `leveldb` library. If I make changes to the generated code, I assume it'll get rewritten next time someone generates it?
