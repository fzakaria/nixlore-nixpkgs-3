From: "DarkGuibrine" <DarkGuibrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keyguard: 3.11.0 -> 4.1.0
Date: Tue, 29 Dec 2026 14:53:11 +0000
Message-ID: <604029.c8189463468@nixpkgs.nixlore.dev>
In-Reply-To: <604029@nixpkgs.nixlore.dev>
References: <604029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604029#issuecomment-8189463468
X-GitHub-Login: DarkGuibrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229145311.tzKhjIF9yNmQxnMoLCE3gaCzG5S1gngL0OYlIYdYzIw@z>

The review-gha failed because of jetbrains-jdk-no-jcef-21, a keyguard dependency that is broken on master, not because of this PR. Its fix already exists in #607415. The local build of the update passed; I will run the review-gha again once the PR with the fix has been merged.
