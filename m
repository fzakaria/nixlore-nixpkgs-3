From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: shrink output size / closure
Date: Thu, 19 Jul 2018 16:11:24 +0000
Message-ID: <43813.c406331823@nixpkgs.nixlore.dev>
In-Reply-To: <43813@nixpkgs.nixlore.dev>
References: <43813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43813#issuecomment-406331823
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since bazel ships with a full jdk, building the minimal JDK that is mentioned in the document could reduce the size by about `50 MB` if I read that correctly.
