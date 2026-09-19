From: "ornicar" <ornicar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] elk: 7.x -> 8.19.25 (elasticsearch, logstash, beats); drop journalbeat
Date: Sat, 19 Sep 2026 10:17:13 +0000
Message-ID: <525946.c5740989234@nixpkgs.nixlore.dev>
In-Reply-To: <525946@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946#issuecomment-5740989234
X-GitHub-Login: ornicar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260919101713.RZCJjpPKGnZTbRddqEiaiJjLfLIHPXhtQd1zyWKCInU@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525946`
Commit: `0638356fbf16ab929ea933bd11b37cf4cfa071de`

---
### `x86_64-linux`

  ⏩ 12 packages present in ofBorg's evaluation, but not found in the checkout:

- auditbeat7
- elasticsearch7
- elasticsearchPlugins.ingest-attachment
- elasticsearchPlugins.repository-gcs
- elasticsearchPlugins.repository-s3
- elasticsearchPlugins.search-guard
- heartbeat7
- logstash7
- logstash7-oss
- metricbeat7
- packetbeat7
- filebeat7

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 12 packages built:

- auditbeat (auditbeat8)
- elasticsearch (elasticsearch8)
- elasticsearchPlugins.analysis-icu
- elasticsearchPlugins.analysis-kuromoji
- elasticsearchPlugins.analysis-phonetic
- elasticsearchPlugins.analysis-smartcn
- elasticsearchPlugins.discovery-ec2
- filebeat (filebeat8)
- heartbeat (heartbeat8)
- logstash (logstash8)
- metricbeat (metricbeat8)
- packetbeat (packetbeat8)
