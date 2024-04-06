From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk-222.0.0: "The signurl command requires the pyopenssl library"
Date: Sat, 06 Apr 2024 02:36:51 +0000
Message-ID: <67094.c2040898215@nixpkgs.nixlore.dev>
In-Reply-To: <67094@nixpkgs.nixlore.dev>
References: <67094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67094#issuecomment-2040898215
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#301986 fixes it for `gcloud storage sign-url` but gsutil is still broken due to GoogleCloudPlatform/gsutil#1753
