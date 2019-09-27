From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Fri, 27 Sep 2019 14:44:33 +0000
Message-ID: <68135.r294373325@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#pullrequestreview-294373325
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've reviewed the failing packages on Darwin

|  package  | build status |
|------------------------------|------------------ |
| circleci-cli                 | ✓                |
| conftest                     | ✓                |
| git-lfs                      | ✓                |
| prometheus-varnish-exporter  | ✓                |
| prometheus                   | ✓                |
| dcrd                         | ✓                |
| dcrwallet                    | ✓                |
| gitaly                       | broken in master |
| hyperledger-fabric           | ✓                |
| openshift                    | ✓                |
| packetbeat                   | broken in master |
| prometheus-apcupsd-exporter  | ✓                |
| prometheus-blackbox-exporter | ✓                |
| qsyncthingtray               | broken in master |
| wireguard-go                 | broken in master |
| wireguard-tools              | broken in master |

Reviewed-by: marsam <marsam@users.noreply.github.com>
