From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Tue, 18 Feb 2020 21:08:03 +0000
Message-ID: <80379.c587850627@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-587850627
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the quick option wont work, if someone has `google_auth` and `google_api_core` in their environment, they will only be able to pick up one of those files, but not both (because they both share the same namespace). This is an instance that the unit tests demonstrate the package is in a defunct state. For ZHF, I would just disable.
