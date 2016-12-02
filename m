From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rox-filer: init at 2.11
Date: Fri, 02 Dec 2016 19:04:17 +0000
Message-ID: <20854.c264535015@nixpkgs.nixlore.dev>
In-Reply-To: <20854@nixpkgs.nixlore.dev>
References: <20854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20854#issuecomment-264535015
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@proteansec the other implementation had an issue with trying to download xml schema during the build; a cursory look at this version suggests that will be a problem here, too (network access is disallowed within the build sandbox).
