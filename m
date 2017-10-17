From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Tue, 17 Oct 2017 08:51:21 +0000
Message-ID: <30434.c337163428@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-337163428
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp Strange! What happens to you with `sudo nix-build --option build-use-sandbox true -A tensorflow` (`sudo` is important but don't worry, it won't result in builds from `root`)?

EDIT: but just to be sure: `nix-daemon` works for you, i.e. builds are usually done from `nixbld*` users -- correct?
