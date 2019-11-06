From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Wed, 06 Nov 2019 10:50:01 +0000
Message-ID: <71328.r311998267@nixpkgs.nixlore.dev>
In-Reply-To: <71328@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#pullrequestreview-311998267
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this and it works as inteded 🎉 🎆. Other than the few nits, LGTM.

One thing: ideally systemd would implement network namespace creation [natively](https://github.com/systemd/systemd/pull/11710#issuecomment-469261213). Until that day, we have to resort to scripting.
