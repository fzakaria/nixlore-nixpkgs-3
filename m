From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud: init at 10.0.0
Date: Mon, 19 Sep 2016 14:34:37 +0000
Message-ID: <18761.r561865@nixpkgs.nixlore.dev>
In-Reply-To: <18761@nixpkgs.nixlore.dev>
References: <18761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18761#pullrequestreview-561865
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is coming from the owncloud derivation, but the `versiona = version` could be replaced by a more idiomatic `inherit version;` and changing all `versiona` to `version`.
