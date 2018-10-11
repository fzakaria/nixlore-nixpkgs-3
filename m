From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dit: 0.4 -> 0.5
Date: Thu, 11 Oct 2018 13:19:39 +0000
Message-ID: <39505.c428952157@nixpkgs.nixlore.dev>
In-Reply-To: <39505@nixpkgs.nixlore.dev>
References: <39505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39505#issuecomment-428952157
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) The merge conflict is just due to the removed unused `lib` argument.

Suggestion: revert the change trying to make this work on darwin, as this update works on linux and does bring in an update. Work for darwin port later on.
