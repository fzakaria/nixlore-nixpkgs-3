From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add enableIfSupported helper
Date: Fri, 02 Mar 2018 20:12:34 +0000
Message-ID: <36226.c370039386@nixpkgs.nixlore.dev>
In-Reply-To: <36226@nixpkgs.nixlore.dev>
References: <36226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36226#issuecomment-370039386
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I don't think we want the "heavy" version. We should be avoiding ad-hoc asserts in package especially after https://github.com/NixOS/nixpkgs/pull/34444/ lands.
