From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 0.12.1 -> 0.13.0
Date: Sun, 24 Jun 2018 20:27:19 +0000
Message-ID: <42336.c399785171@nixpkgs.nixlore.dev>
In-Reply-To: <42336@nixpkgs.nixlore.dev>
References: <42336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42336#issuecomment-399785171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42336&attempt_id=6a94abd7-60c7-4540-81db-b44dd8ed4f1a)

Attempted: streamlink

Partial log (click to expand)
```
test_can_handle_url (tests.test_plugin_viasat.TestPluginViasat) ... ok
test_json_encoding (tests.test_plugin_api_http_session.TestPluginAPIHTTPSession) ... ok
test_json_encoding_override (tests.test_plugin_api_http_session.TestPluginAPIHTTPSession) ... ok
test_read_timeout (tests.test_plugin_api_http_session.TestPluginAPIHTTPSession) ... ok

----------------------------------------------------------------------
Ran 517 tests in 10.479s

OK (skipped=20)
/nix/store/b0g09aisgi8n7s7nw0wi4m170i5a49cq-streamlink-0.13.0
```
