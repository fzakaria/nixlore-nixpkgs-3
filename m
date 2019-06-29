From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix the compilation of .proto on Darwin
Date: Sat, 29 Jun 2019 16:41:40 +0000
Message-ID: <63879.c506970740@nixpkgs.nixlore.dev>
In-Reply-To: <63879@nixpkgs.nixlore.dev>
References: <63879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63879#issuecomment-506970740
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turned out to be still broken for the `java_proto_library`. I can replicate within my proprietary project all the way back to 0.22 in 555734ededb44788529d392879313ec7045f06e0

EDIT: I'll merge this one without the java test and file a separate PR to deal with it.
