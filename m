From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: add fixed output test case
Date: Tue, 23 Jul 2019 09:31:12 +0000
Message-ID: <63645.c514131744@nixpkgs.nixlore.dev>
In-Reply-To: <63645@nixpkgs.nixlore.dev>
References: <63645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63645#issuecomment-514131744
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build bazel.tests

Adding `recurseIntoAttrs` indeed solves the issue.
