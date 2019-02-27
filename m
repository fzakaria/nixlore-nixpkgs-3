From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGIS problem with ~/.qgis2/qgis.db permissions
Date: Wed, 27 Feb 2019 15:41:57 +0000
Message-ID: <37042.c467912030@nixpkgs.nixlore.dev>
In-Reply-To: <37042@nixpkgs.nixlore.dev>
References: <37042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37042#issuecomment-467912030
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

This problem have been fixed upstream (see https://github.com/qgis/QGIS/pull/7263) and will not be present in QGIS-3.

The fix has been backported in NixOS for QGIS-2.18 (https://github.com/NixOS/nixpkgs/pull/54554).

I close the issue.
