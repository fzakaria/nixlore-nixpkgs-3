From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] bazel, tensorflow: enable Darwin source build
Date: Sat, 24 Mar 2018 23:37:09 +0000
Message-ID: <37608.c375932911@nixpkgs.nixlore.dev>
In-Reply-To: <37608@nixpkgs.nixlore.dev>
References: <37608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37608#issuecomment-375932911
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I cleaned it up quite a bit and added conditionals on everything. Rebuilt py27 + py36 and both succeeded!
