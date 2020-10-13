From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmoji-black,openmoji-color: init at 12.0.0
Date: Tue, 13 Oct 2020 05:09:16 +0000
Message-ID: <70177.r507071524@nixpkgs.nixlore.dev>
In-Reply-To: <70177@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177#pullrequestreview-507071524
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the build should be refactored to use the upstream `npm run generate-font`. It looks like we are currently building in an unsupported way. That is probably why the build fails for us, but presumably succeeds upstream.
