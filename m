From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 9
Date: Thu, 17 Nov 2016 12:50:37 +0000
Message-ID: <20462.c261238858@nixpkgs.nixlore.dev>
In-Reply-To: <20462@nixpkgs.nixlore.dev>
References: <20462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20462#issuecomment-261238858
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc We have libvirt 2.2.0 both in `master` and `release-16.09` and it includes the fix for CVE-2015-5313 (https://github.com/libvirt/libvirt/commit/034e47c338b13a95cf02106a3af912c1c5f818d7), so we should be fine.
