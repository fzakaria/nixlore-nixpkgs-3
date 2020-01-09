From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Thu, 09 Jan 2020 19:09:15 +0000
Message-ID: <76420.c572708639@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-572708639
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kolaente I've look into these tests. The one you have shown me are only for NixOS modules.
I need to add a checkPhase in the package, I will have to try it out, but I think the test will create a project from scratch and test if everything works correctly. (the same as the repo, it's only the result of flutter create)
