From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wrap Qt applications
Date: Thu, 31 Jan 2019 02:42:33 +0000
Message-ID: <54525.c459193524@nixpkgs.nixlore.dev>
In-Reply-To: <54525@nixpkgs.nixlore.dev>
References: <54525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54525#issuecomment-459193524
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I kind of thought that was an intentional design decision in qt infra to allow different qt runtimes

Dynamically loading Qt plugins at runtime is intentional, and this pull request does not alter that. This pull request addresses the fact that it is much, much too easy to mix Qt versions--which always ends badly.
