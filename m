From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.28.0 -> 0.28.1
Date: Mon, 12 Aug 2019 15:39:21 +0000
Message-ID: <66402.c520477889@nixpkgs.nixlore.dev>
In-Reply-To: <66402@nixpkgs.nixlore.dev>
References: <66402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66402#issuecomment-520477889
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch yes precisely. Darwin ofborg is still unstable. I built `bazel` and `bazel.tests` on both Linux & Darwin locally and it worked well. I also checked the changes upstream, was just a logical change in the java code with no changes to the dependencies.
