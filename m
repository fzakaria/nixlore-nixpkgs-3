From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My DNS setup no longer works.
Date: Sun, 05 Mar 2017 17:23:17 +0000
Message-ID: <23431.c284244885@nixpkgs.nixlore.dev>
In-Reply-To: <23431@nixpkgs.nixlore.dev>
References: <23431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23431#issuecomment-284244885
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The zombification of `named` is a symptom. 

The problem appears to be bind violating seccomp policies and being killed.
