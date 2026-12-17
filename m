From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypalazzetti: 0.2.1 -> 0.3.0
Date: Thu, 17 Dec 2026 09:55:08 +0000
Message-ID: <603597.c7802123017@nixpkgs.nixlore.dev>
In-Reply-To: <603597@nixpkgs.nixlore.dev>
References: <603597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603597#issuecomment-7802123017
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603597`
Commit: `86e56d7a55eb13e1488b955fcc42402b7bff6fa4`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- tests.home-assistant-components.palazzetti

  ✅ 2 packages built:

- python314Packages.pypalazzetti
- python313Packages.pypalazzetti

---

tests.home-assistant-components.palazzetti
<pre>ERROR tests/components/palazzetti/test_config_flow.py::test_dhcp_already_configured - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_config_flow.py::test_reconfigure_flow - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_config_flow.py::test_reconfigure_flow_cannot_connect - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_config_flow.py::test_reconfigure_flow_unique_id_mismatch - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_diagnostics.py::test_entry_diagnostics - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_init.py::test_load_unload_config_entry - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_init.py::test_device - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_init.py::test_setup_entry_failure[communication_error] - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_init.py::test_setup_entry_failure[validation_error] - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_init.py::test_setup_entry_connect_false - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_init.py::test_setup_entry_update_false - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_init.py::test_update_failure[communication_error] - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_init.py::test_update_failure[validation_error] - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_init.py::test_update_state_false - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_number.py::test_all_entities - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_number.py::test_async_set_data_power - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_number.py::test_async_set_data_fan - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_sensor.py::test_all_entities - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
ERROR tests/components/palazzetti/test_sensor.py::test_disabled_by_default - AttributeError: Mock object has no attribute &#x27;update_state&#x27;
============================== 29 errors in 1.92s ==============================</pre>
